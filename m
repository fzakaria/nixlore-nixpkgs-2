From: "Sohalt" <Sohalt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bbin: init at 0.1.4
Date: Fri, 11 Nov 2022 13:08:00 +0000
Message-ID: <200195.c1311677784@nixpkgs.nixlore.dev>
In-Reply-To: <200195@nixpkgs.nixlore.dev>
References: <200195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200195#issuecomment-1311677784
X-GitHub-Login: Sohalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @AndersonTorres for the review! I addressed all your points.
However I currently get
```
24:   ["bb" "--deps-root" script-root "--config" (str tmp-edn)
25:         script-main-opts-first script-main-opts-second
26:         "--"])
27: 
28: (process/exec (into base-command *command-line-args*))
    ^--- exec is not supported in non-GraalVM environments
```
when trying to execute a script installed with bbin.
Not entirely sure what's going on there, since babashka is using GraalVM.
Maybe some of the babashka maintainers know more? cc @bandresen @bhougland @DerGuteMoritz @jlesquembre @thiagokokada
