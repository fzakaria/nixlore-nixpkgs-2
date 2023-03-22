From: "dylanmtaylor" <dylanmtaylor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terraform-providers.scalr: init at 1.0.4
Date: Wed, 22 Mar 2023 03:10:13 +0000
Message-ID: <222376.c1478861044@nixpkgs.nixlore.dev>
In-Reply-To: <222376@nixpkgs.nixlore.dev>
References: <222376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222376#issuecomment-1478861044
X-GitHub-Login: dylanmtaylor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Currently we have 140 providers, 137 work as is and 3 require a single line fix.
> 
> This adds a bunch of complexity that will only be of immediate benefit to one or two providers and will quite likely be of little benefit long term while increasing the overall maintenance burden.

I completely understand where you are coming from. On the flip side, there are thousands of `default.nix` files with logic and workarounds that are only of benefit to one package. I'd hardly say that doesn't make it a bad idea to package them if someone is willing to maintain it (as I am willing to maintain my code in this case), and if there are users of the package/provider that would benefit from it (and there are, evidenced by the fact that these packages have requests on nixpkgs). What if I were to break out the GitHub packages into a "terraform-providers-github" folder and have a separate script and workflow for them that I maintain and not touch your update script at all? We'd lose the benefit of having it all in one place, but I could maintain it independently and you wouldn't have to worry about bugs in my code breaking existing TFC packages.
