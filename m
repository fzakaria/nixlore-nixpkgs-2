From: "Djabx" <Djabx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kustomize: 4.5.4 -> 5.0.2
Date: Fri, 07 Apr 2023 08:18:31 +0000
Message-ID: <224075.c1500060585@nixpkgs.nixlore.dev>
In-Reply-To: <224075@nixpkgs.nixlore.dev>
References: <224075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224075#issuecomment-1500060585
X-GitHub-Login: Djabx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zaninime I'm using NixOS... but I always feel like I'm doing blakc magic as an sorcerer's apprentice.

Here I just want to update a package version, but how to do it, there is "easy and dump" way to do it. You give insight on `nix hash` (witch I have btw) but how to use it ? on what ?...

So i write `hash = ""` in local... build watch the build crashed telling me the hash it want, replace, rebuild until next step.
I'm not really in power here...

And BTW, that how I removed the vendor line, because with it I had:

```
go: -mod may only be set to readonly when in workspace mode, but it is set to "vendor"
        Remove the -mod flag to use the default readonly value,
        or set GOWORK=off to disable workspace mode.
error: builder for '/nix/store/qk5qsnkzdpmydlq5vpdpy8l4i7yljiax-kustomize-5.0.1.drv' failed with exit code 1;
       last 10 log lines:
       > unpacking sources
       > unpacking source archive /nix/store/pajwdwj8yl6ckf23lpjpc3b7h1bnmr7h-source
       > source root is source
       > patching sources
       > configuring
       > building
       > Building subPackage .
       > go: -mod may only be set to readonly when in workspace mode, but it is set to "vendor"
       >         Remove the -mod flag to use the default readonly value,
       >        or set GOWORK=off to disable workspace mode.
 ```

Removed the vendor line and no more build error...but I feel guilty..
