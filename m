From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package terraform-provider-libvirt-0.6.2 is not supported on x86_64-darwin
Date: Mon, 21 Sep 2020 15:06:02 +0000
Message-ID: <98398.c696175526@nixpkgs.nixlore.dev>
In-Reply-To: <98398@nixpkgs.nixlore.dev>
References: <98398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98398#issuecomment-696175526
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So it looks like `terraform-provider-libvirt-0.6.2` is the issue here. It's pulled in by `terraform.full` on this line:

https://github.com/NixOS/nixpkgs/blob/d3b47f15561ce11f589fdea3ddb8e7839ef825f8/pkgs/applications/networking/cluster/terragrunt/default.nix#L26

I don't like the `terraform.full` usage personally because I'm fine with terraform grabbing providers on the fly.


You can try put this in `~/.config/nixpkgs/overlays.nix`:

```nix
[
  (self: super: {
    terragrunt = super.terragrunt.overrideAttrs (oldAttrs: {
      postInstall = ''
        wrapProgram $out/bin/terragrunt \
          --set TERRAGRUNT_TFPATH ${super.stdenv.lib.getBin super.terraform}/bin/terraform
      '';
    });
  })
]
```

If you did want to use the terraform providers in nixpkgs I guess you'll want to override `terraform.full` instead.
