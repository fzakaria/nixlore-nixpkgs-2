From: "binarin" <binarin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/pam: ability to calls an external command
Date: Fri, 29 Nov 2024 14:19:17 +0000
Message-ID: <90488.c2507911071@nixpkgs.nixlore.dev>
In-Reply-To: <90488@nixpkgs.nixlore.dev>
References: <90488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90488#issuecomment-2507911071
X-GitHub-Login: binarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Lqp1 Now it's possible to add `pam_exec` in any place you want, something like that:

```nix
security.pam.services.login.rules.session.env-pre-systemd = {
  order = config.security.pam.services.login.rules.session.systemd.order - 1;
  enable = true;
  control = "optional";
  modulePath = "${config.security.pam.package}/lib/security/pam_exec.so";
  args = [
    "debug" "log=/var/run/pe-001.log" "${envDumper}"
  ];
};
```
