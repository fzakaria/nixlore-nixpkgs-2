From: "kaldonir" <kaldonir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_nix-serve:_cannot_determine_user=E2=80=99s_home_directory?=
Date: Fri, 04 Feb 2022 09:22:24 +0000
Message-ID: <154260.c1029793967@nixpkgs.nixlore.dev>
In-Reply-To: <154260@nixpkgs.nixlore.dev>
References: <154260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154260#issuecomment-1029793967
X-GitHub-Login: kaldonir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We've seen this for our binary cache as well:
> 
> ```
> Feb 03 18:13:22 build01 nix-serve-start[1507]: 2022/02/03-18:13:22 Starman::Server (type Net::Server::PreFork) starting! pid(1507)
> Feb 03 18:13:22 build01 nix-serve-start[1507]: Binding to TCP port 5000 on host 0.0.0.0 with IPv4
> Feb 03 18:13:22 build01 nix-serve-start[1507]: Setting gid to "62540 62540 62540"
> Feb 03 18:22:00 build01 nix-serve-start[1532]: cannot determine user's home directory at /nix/store/9xbi339zak6p6130f8cbamaaxhclz4hq-nix-serve-0.2-e4675e3/li>
> Feb 03 18:22:00 build01 nix-serve-start[1530]: cannot determine user's home directory at /nix/store/9xbi339zak6p6130f8cbamaaxhclz4hq-nix-serve-0.2-e4675e3/li>
> Feb 03 18:22:00 build01 nix-serve-start[1531]: cannot determine user's home directory at /nix/store/9xbi339zak6p6130f8cbamaaxhclz4hq-nix-serve-0.2-e4675e3/li>
> Feb 03 18:22:00 build01 nix-serve-start[1529]: cannot determine user's home directory at /nix/store/9xbi339zak6p6130f8cbamaaxhclz4hq-nix-serve-0.2-e4675e3/li>
> Feb 03 18:22:00 build01 nix-serve-start[1531]: cannot determine user's home directory at /nix/store/9xbi339zak6p6130f8cbamaaxhclz4hq-nix-serve-0.2-e4675e3/li>
> ```

If it helps pin-point the root cause of this issue: This was triggered by a reboot of the server. `nixos-rebuild switch` without a reboot has not yet lead to this issue.
