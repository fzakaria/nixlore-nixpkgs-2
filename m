From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform.withPlugins: load providers from libexec
Date: Thu, 27 Jan 2022 20:22:37 +0000
Message-ID: <155477.c1023607407@nixpkgs.nixlore.dev>
In-Reply-To: <155477@nixpkgs.nixlore.dev>
References: <155477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155477#issuecomment-1023607407
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to use `terraform providers lock -fs-mirror=${terraform-full}/libexec/terraform-providers` (1.1.4) with this change now results in errors:
```
registry.terraform.io/hashicorp/google: no available releases match the given constraints 4.7.0
registry.terraform.io/hashicorp/local: no available releases match the given constraints 2.1.0
... and so on
```

I'm not entirely sure what the problem is here, my guess is that it doesn't like that the paths now contain symlinked components. I'm reverting locally for now, but please do suggest workarounds/solutions if you know what's going on!
