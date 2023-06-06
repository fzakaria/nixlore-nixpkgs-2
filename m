From: "foo-dogsquared" <foo-dogsquared@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zitadel-tools: init at 0.4.0
Date: Tue, 06 Jun 2023 14:58:28 +0000
Message-ID: <234501.rc1219810589@nixpkgs.nixlore.dev>
In-Reply-To: <234501.patch.9d519307e3fe@nixpkgs.nixlore.dev>
References: <234501@nixpkgs.nixlore.dev> <234501.patch.9d519307e3fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234501#discussion_r1219810589
X-GitHub-Login: foo-dogsquared
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/zitadel-tools/default.nix b/pkgs/tools/misc/zitadel-tools/default.nix

You could set the version by setting the `ldflags` with `-X main.version=${version}`.

```nix
ldflags = [
  "-s" "-w"
  "-X main.version=${version}"
];
```

You could also set the other variables (i.e., `date`, `commit`) in this way.
