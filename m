From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: naming issues: dotnet-sdk dotnet-runtime dotnet-aspnetcore
Date: Mon, 16 Oct 2023 12:49:25 +0000
Message-ID: <260915.c1764417080@nixpkgs.nixlore.dev>
In-Reply-To: <260915@nixpkgs.nixlore.dev>
References: <260915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260915#issuecomment-1764417080
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> TLDR I'm ok with `-sts` and `-lts`, but I wouldn't add `-preview`

That seems fine to me :+1: 

>     1. Some packages have no version and some do. Which is inconsistent at least within nixpkgs itself.

Can you elaborate on that? Do you mean that the packages don't specify the SDK version, or that they use the aliases with no versions (ie. `dotnet-sdk`)? If the first, tha's fine, cause `buildDotnetModule` should use the latest LTS as the default (adding a `-lts` could help with maintaining that tbh). If the second, then true, that's a problem, and we should make an issue with a list of packages that have this problem, and work on how to best discourage such pattern.
