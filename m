From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kotatogram-desktop: 1.4.1 -> 1.4.9 and add Darwin support
Date: Tue, 07 Dec 2021 19:02:44 +0000
Message-ID: <148672.c988190817@nixpkgs.nixlore.dev>
In-Reply-To: <148672@nixpkgs.nixlore.dev>
References: <148672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148672#issuecomment-988190817
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should be ready for the review now, should I call Darwin maintainers somehow explicitly (I have a friend with macOS who helped me to ensure that it builds & runs at least)?

Although, I had to patch out calls for APIs newer than 10.12 like requesting permissions and etc, nixpkgs also doesn't seem to have iconutil for some reason (I replaced it with png2icns, but looks like that makes 2x icons out of the train), headers of system libraries in nixpkgs seem to have some `check` macros that forced me to insert `#undef check` in a lot of files and the headers don't seem to have API_AVAILABLE macros for some reason.
