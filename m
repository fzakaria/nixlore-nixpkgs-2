From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pcscd's nixos module by default returns policykit auth errors
Date: Thu, 29 Apr 2021 19:50:57 +0000
Message-ID: <121121.c829548768@nixpkgs.nixlore.dev>
In-Reply-To: <121121@nixpkgs.nixlore.dev>
References: <121121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121121#issuecomment-829548768
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my case, I receive that error, and the workaround results in:

```
Apr 29 12:43:35 euler pcscd[33855]: 00000000 auth.c:119:IsClientAuthorized() Error in authorization: GDBus.Error:org.freedesktop.PolicyKit1.Error.Failed: Action org.debian.pcsc-lite.access_pcsc is not registered
```

And indeed, `pkaction` doesn't list any `org.debian.pcsc-lite.*` actions. So I also had to add this to register the pcsclite actions:

```nix
{
  environment.systemPackages = [ pkgs.pcsclite ];
}
```

In order to get the polkit rule to work.
