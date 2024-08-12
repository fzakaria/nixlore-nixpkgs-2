From: "duament" <duament@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: pam_ssh_agent_auth: Support ed25519-sk
Date: Mon, 12 Aug 2024 07:17:18 +0000
Message-ID: <195942.c2283260144@nixpkgs.nixlore.dev>
In-Reply-To: <195942@nixpkgs.nixlore.dev>
References: <195942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195942#issuecomment-2283260144
X-GitHub-Login: duament
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@master-hax I'm now using `pam_rssh`. It works perfectly except it lacks a nixos module.

Here's my config:
```nix
security.pam.services.sudo.text = lib.mkDefault (lib.mkBefore ''
  auth sufficient ${pkgs.pam_rssh}/lib/libpam_rssh.so auth_key_file=/etc/ssh/authorized_keys.d/rvfg
'');
security.sudo.extraConfig = ''
  Defaults env_keep+=SSH_AUTH_SOCK
'';
```

I guess we may close this issue since the upstream is unmaintained for years.
