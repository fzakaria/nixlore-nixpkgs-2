From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix `extendModules` anonymous module numbering
Date: Fri, 10 Jun 2022 09:47:43 +0000
Message-ID: <177080.c1152181153@nixpkgs.nixlore.dev>
In-Reply-To: <177080@nixpkgs.nixlore.dev>
References: <177080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177080#issuecomment-1152181153
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is insufficient. The keys still collide where they shouldn't, probably when more than one option value extends the modules in the same file. Adding `loc` seems like it might have helped, but it is not necessary. See #177157 for a simpler solution.
