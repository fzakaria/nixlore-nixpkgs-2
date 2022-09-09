From: "charles-dyfis-net" <charles-dyfis-net@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nuget-to-nix: add support for powershellgallery.com OData API (#190202)
Date: Fri, 09 Sep 2022 16:14:15 +0000
Message-ID: <190219.c1242176490@nixpkgs.nixlore.dev>
In-Reply-To: <190219@nixpkgs.nixlore.dev>
References: <190219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190219#issuecomment-1242176490
X-GitHub-Login: charles-dyfis-net
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> BTW, I'm not as confident as I'd like to be that the `pkg_name` and `pkg_version` extracted from filenames inside the nuget cache are always correct. Feedback on that point would be appreciated -- will want to use XMLStarlet to extract that data if the filenames aren't always reliable (as they seem to be in the limited test cases I've evaluated).

As of d493cd0 (which will shortly be rebased into the PR itself), we're returning to extracting name and ID from the `.nuspec` files (but doing it with a real XML parser instead of with sed). This corrects the case-sensitivity issues, and should otherwise make common-case behavior when not using powershellgallery.com sources identical to that of the pre-PR code.
