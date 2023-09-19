From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sshd: Specify connection parameters for configuration validation
Date: Tue, 19 Sep 2023 13:12:20 +0000
Message-ID: <256090.c1725483520@nixpkgs.nixlore.dev>
In-Reply-To: <256090@nixpkgs.nixlore.dev>
References: <256090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256090#issuecomment-1725483520
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I'm sorry for the breakage, @CRTified.

I tested this PR with my config and it works fine, so no objections on my side.  In particular: Your PR accepts `sshd_config` files with

* `RequiredRSASize 16384`
* `Match User root`
* `Match Group rsync LocalPort 10022`
* `HostKey /path/to/a/file/unaccessible/by/the/validation/code`

and (rightfully) rejects

* unknown directives like `dummy dummy`
* unknown directives in a `Match` block, even if that block is not triggered by the parameters in `-C`
* unknown algorithms like `KexAlgorithms +dummy`

I also observed the problem with `-T` that you reported, and I also don't understand how these different validation options `-t`, `-T` and `-G` are supposed to be used.  But the results listed above are what I would expect from a config validation.

Concerning the `-C` options: I expanded the validation commandline so that it covers all possible "connection specifications" as listed in the `sshd` man page:

```
-C user=alice -C host=somehost -C laddr=192.0.0.8 -C lport=22 -C rdomain=0 -C addr=192.0.0.8
```

and it still worked fine with all the good and bad settings listed above.  We might want to add these "dummy" parameters to the validation command and hope that reduces the probability of someone hitting a valid `sshd_config` that is rejected due to missing parameters as you experienced.  But it is not clear to me if this is really helpful, or if doing so would actually increase this risk, as those parameters are purely artificial.

Without good arguments, my gut feeling suggests to use this PR as it is: It solves your problem, @CRTified, without resurrecting my problem (`RequiredRSASize` > 3072), so it is certainly an improvement.

One last thought: In situations with many ssh port or listen address specifications, validation will require several `sshd` invokations now.  Maybe it might be a good idea to split off the validation into a separate derivation which is then added to `config.system.checks`. On slower machines, this can then run in parallel with the preparation of `/etc` and other things that depend on the `sshd_config`.
