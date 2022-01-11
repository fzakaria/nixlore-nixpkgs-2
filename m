From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] glibc: 2.33-108 -> 2.34-115
Date: Tue, 11 Jan 2022 00:26:55 +0000
Message-ID: <133431.c1009481915@nixpkgs.nixlore.dev>
In-Reply-To: <133431@nixpkgs.nixlore.dev>
References: <133431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133431#issuecomment-1009481915
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed a few more packages and changed a few older fixes: it bothered me that `catch{,2}` is now in the build-closure of a few packages that don't even run tests (previously it was already an issue that tests were compiled, but never executed). I solved that by either setting `doCheck = true;` - if possible - or by disabling the tests altogether.
