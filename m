From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.hashicorp.terraform: Init at 2.3.0
Date: Sat, 23 Jan 2021 21:27:11 +0000
Message-ID: <110505.c766182111@nixpkgs.nixlore.dev>
In-Reply-To: <110505@nixpkgs.nixlore.dev>
References: <110505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110505#issuecomment-766182111
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is what I've tried till now, but still getting an error:
```nix
hashicorp.terraform = ((vscode-utils.extensionFromVscodeMarketplace {
  name = "terraform";
  publisher = "hashicorp";
  version = "2.3.0";
  sha256 = "0696q8nr6kb5q08295zvbqwj7lr98z18gz1chf0adgrh476zm6qq";
}).overrideAttrs (oldAttrs: {
  buildInputs = oldAttrs.buildInputs ++ [ pkgs.terraform-ls ];

  meta = with lib; {
    license = licenses.mit;
  };
}));
```

After going through the source of the extension, I think building from source and replacing these [lines](https://github.com/hashicorp/vscode-terraform/blob/ac6849c4e48c11f851782f4817b312194a571af1/src/extension.ts#L228-L238) with `command = "[TERRAFORM LS PATH]"` should do the trick.
