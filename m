From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea: Added option `sandbox` to be able to disable systemd sanboxing
Date: Fri, 07 Aug 2020 04:27:45 +0000
Message-ID: <94756.c670314712@nixpkgs.nixlore.dev>
In-Reply-To: <94756@nixpkgs.nixlore.dev>
References: <94756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94756#issuecomment-670314712
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@asbachb  can try this variant:
```
systemd.services.gitea.serviceConfig = lib.mkForce {
  ProtectHome = false;
  PrivateDevices = false;
  ProtectKernelTunables = false;
  ProtectKernelModules = false;
  ProtectControlGroups = false;
...
};
```
