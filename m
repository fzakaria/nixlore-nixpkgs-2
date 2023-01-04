From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vivaldi-widevine: 4.10.2449.0 -> 4.10.2557.0
Date: Wed, 04 Jan 2023 04:48:08 +0000
Message-ID: <208534.c1370484155@nixpkgs.nixlore.dev>
In-Reply-To: <208534@nixpkgs.nixlore.dev>
References: <208534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208534#issuecomment-1370484155
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> why your bot did not update/open a PR for the package widevine-cdm

Looking at https://repology.org/project/widevine-cdm/versions, looks like we are the only distro that ship the package `widevine-cdm` (at least in this name), since repology figure out the latest version from distros that ship that, you cannot auto-bump this with repology's data.

I imagine to auto-bump this with r-ryantm, you can [add an updateScript to this package](https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+add+updateScript+in%3Atitle+is%3Aclosed), but it is actually not clear to me why cannot merge two packages into one if both `vivaldi-widevine` and `widevine-cdm` shares the same source and install the same things (`libwidevinecdm.so`).
