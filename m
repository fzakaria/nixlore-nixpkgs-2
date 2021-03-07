From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/users: require one of users.users.name.{isSystemUser,isNormalUser}
Date: Sun, 07 Mar 2021 14:27:52 +0000
Message-ID: <115332.c792287827@nixpkgs.nixlore.dev>
In-Reply-To: <115332@nixpkgs.nixlore.dev>
References: <115332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115332#issuecomment-792287827
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm glad you asked. For a long time I have been observing issues in nixos related to state directory provisioning. `createHome` is the culprit of some of these issues, but there are other sources too. Here are a few points which should highlight why `createHome` is a bad idea for system users which are provisioned for system services:

- `createHome` and `mkdir` can be a bit [too presumptuous](https://github.com/NixOS/nixpkgs/issues/92473) about the underlying filesystem that `users.users.<name>.home` points to: https://github.com/NixOS/nixpkgs/issues/80827
- `createHome` enforces permissions on system activation, not service activation: https://github.com/NixOS/nixpkgs/pull/106995
  - this causes confusion on why permissions on the `.home` directory change and [breaks](https://github.com/NixOS/nixpkgs/pull/115317) a [number](https://github.com/NixOS/nixpkgs/pull/110722) of [services](https://github.com/NixOS/nixpkgs/issues/81910), presumably more we aren't aware of yet
- there is **no** way to modify permissions reliably on directories provisioned by `createHome`
