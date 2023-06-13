From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unity - No usable version of libssl was found
Date: Tue, 13 Jun 2023 21:09:48 +0000
Message-ID: <205019.c1590031529@nixpkgs.nixlore.dev>
In-Reply-To: <205019@nixpkgs.nixlore.dev>
References: <205019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205019#issuecomment-1590031529
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you're currently experiencing this issue, first try upgrading your editor to the latest point release, which should support OpenSSL 3. 

If you're on a super old version where that does not work (older than 2022), you can add `openssl_1_1` to the unityhub package like so:
```nix
environment.systemPackages = [
  (pkgs.unityhub.override {
    extraLibs = pkgs: with pkgs; [
      openssl_1_1
    ];
  })
];
```
Make sure you restart unityhub between this switch. If it doesn't work, try launching unityhub from terminal to make sure you're using the modified version, or reboot your PC.

Do note that `openssl_1_1` will be removed eventually, and after that point we won't be able to support Unity editor that uses OpenSSL 1.1. The best solution is to update to a version that supports OpenSSL 3.

I'm closing this issue for now, will reopen if there's any additional related issues.
