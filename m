From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mirrors: add cran mirrors
Date: Mon, 03 Apr 2023 02:35:55 +0000
Message-ID: <222993.c1493552923@nixpkgs.nixlore.dev>
In-Reply-To: <222993@nixpkgs.nixlore.dev>
References: <222993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222993#issuecomment-1493552923
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Worked it out, posit doesn't just mirror CRAN binaries it modifies the `DESCRIPTION` file. Our R update script only updates hashes for packages that have been updated, so after switching to posit we now have incorrect hashes for a lot of our tree. Not sure what the best way to deal with this is, but it's not related to this PR.
