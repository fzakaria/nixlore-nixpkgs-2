From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ruby: jit support
Date: Tue, 01 Jun 2021 18:02:48 +0000
Message-ID: <125260.c852335080@nixpkgs.nixlore.dev>
In-Reply-To: <125260@nixpkgs.nixlore.dev>
References: <125260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125260#issuecomment-852335080
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Our solution was something like this in our overlay:
```nix
self: super: {
  ruby_2_7_jit = super.ruby_2_7.override { jitSupport = true; };

  gitaly = super.callPackage ./gitlab/gitaly { ruby = self.ruby_2_7_jit; };
  gitlab = super.callPackage ./gitlab { ruby = self.ruby_2_7_jit; };
  gitlab-ee = super.callPackage ./gitlab { gitlabEnterprise = true; ruby = self.ruby_2_7_jit; };
  gitlab-shell = super.callPackage ./gitlab/gitlab-shell { ruby = self.ruby_2_7_jit; };
}
```

Maybe it's a good idea to do that to applications like GitLab where the closure size does not matter (it has 1.6GB for us). Also cc @ajs124
