From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Evaluation-time checking of systemd units
Date: Mon, 03 Jan 2022 18:50:10 +0000
Message-ID: <153369.c1004286505@nixpkgs.nixlore.dev>
In-Reply-To: <153369@nixpkgs.nixlore.dev>
References: <153369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153369#issuecomment-1004286505
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On NixOS 20.03, I used this implementation:

```nix
    # Example:
    #   serviceUnitOf cfg.systemd.services.myservice == "myservice.service"
    serviceUnitOf = service: "${service._module.args.name}.service";
```

so I could write:

```
after = [ (serviceUnitOf config.systemd.services."nginx.service")  ];
```

and that would also fail at evaluation time if the service wasn't defined.

But that stopped working with PR #82751:

https://github.com/NixOS/nixpkgs/pull/82751#issuecomment-960349031

@roberth suggested an improvement in https://github.com/NixOS/nixpkgs/pull/82751#issuecomment-960869264 that I haven't fully gone through yet.

I opened this issue so that we can discuss the concept here properly, instead of in a closed PR.
