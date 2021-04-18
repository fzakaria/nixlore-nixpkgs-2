From: "fiksn" <fiksn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Amazon-init fails due to OOM - t3a.nano ec2 instance with 512 MB RAM
Date: Sun, 18 Apr 2021 10:16:51 +0000
Message-ID: <119760.c821968350@nixpkgs.nixlore.dev>
In-Reply-To: <119760@nixpkgs.nixlore.dev>
References: <119760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119760#issuecomment-821968350
X-GitHub-Login: fiksn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, that is a good way too, what worries me is just too much complexity for the `user-data` file. Already the triple ### is a hack, but I understand there is no other easy alternative. If I got nix to execute it would be in principle possible to execute arbitrary code anyway, the other way around (shell script that writes `configuration.nix` I suppose?) will be more brittle, albeit more generic.

I know this wasn't brought up yet, but just in case somebody mentions it: I'd be more than happy to use `t3a.micro` or better, but unfortunately my use-case requires (a lot of) nano instances. Using bigger machines will make it cost prohibitive very quickly. (Besides I feel this is a bug since NixOS AMI should be working with any kind of instance type in theory.)
