From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security.gnupg: provisioning GnuPG-protected secrets through the Nix store
Date: Fri, 11 Dec 2020 00:17:12 +0000
Message-ID: <93659.c742882783@nixpkgs.nixlore.dev>
In-Reply-To: <93659@nixpkgs.nixlore.dev>
References: <93659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93659#issuecomment-742882783
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've updated according to @rycee's review. Beware that I've also removed `wantedBy = ["multi-user.target"];` for the decrypting services, to avoid decrypting unused secrets, this means that you now **must** add `systemd` dependencies indications (`after`/`before` and `requires`/`requiredBy` or `wants`/`wantedBy`+`postStart = "systemctl reload foo"`), example:
```
security.gnupg.secrets."tor/onion/${onion}/hs_ed25519_secret_key" = {
  systemdConfig.before = [ "tor.service" ];
  systemdConfig.requiredBy = [ "tor.service" ];
};
```
I've also moved `postStart` and `postStop` to `systemdConfig.postStart` and `systemdConfig.postStop`.
