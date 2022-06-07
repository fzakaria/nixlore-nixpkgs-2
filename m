From: "flexagoon" <flexagoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mullvad-vpn: split tunneling doesn't work, mullvad-exclude fails with "Cannot set the cgroup", "Permission denied"
Date: Tue, 07 Jun 2022 21:19:35 +0000
Message-ID: <176603.c1149178617@nixpkgs.nixlore.dev>
In-Reply-To: <176603@nixpkgs.nixlore.dev>
References: <176603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176603#issuecomment-1149178617
X-GitHub-Login: flexagoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@piousdeer here is my configuration for mullvad-exclude. Just add it to your config and it'll fix the issue.

```nix
security.wrappers.mullvad-exclude = {
  setuid = true;
  owner = "root";
  group = "root";
  source = "${pkgs.mullvad-vpn}/bin/mullvad-exclude";
};
```
