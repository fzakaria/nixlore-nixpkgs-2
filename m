From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS + Steam discussion thread
Date: Thu, 03 Jun 2021 01:23:13 +0000
Message-ID: <108598.c853489577@nixpkgs.nixlore.dev>
In-Reply-To: <108598@nixpkgs.nixlore.dev>
References: <108598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108598#issuecomment-853489577
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Simply removing the line also fixes it:

Shorter workaround: Using `extraProfile` to unset the variable:

```nix
{
  environment.systemPackages = with pkgs; [
    (steam.override { extraProfile = ''unset VK_ICD_FILENAMES''; })
  ];
}
```
