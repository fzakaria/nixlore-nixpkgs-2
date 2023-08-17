From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd-boot: allow splitting entries to xbootldr part
Date: Thu, 17 Aug 2023 13:29:33 +0000
Message-ID: <226692.c1682290452@nixpkgs.nixlore.dev>
In-Reply-To: <226692@nixpkgs.nixlore.dev>
References: <226692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226692#issuecomment-1682290452
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sdht0 as I noted in the linked lanzaboote issue you can use this to workaround for now:

```
config = {
  fileSystems = {
     # ..
      "/efi/EFI/Linux" = { device = "/boot/EFI/Linux"; options = ["bind"];};
      "/efi/EFI/nixos" = { device = "/boot/EFI/nixos"; options = ["bind"];};
    };
}
```
