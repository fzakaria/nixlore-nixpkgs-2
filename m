From: "7FM" <7FM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: keepassxc tests are failing
Date: Mon, 28 Nov 2022 23:57:41 +0000
Message-ID: <192247.c1329898880@nixpkgs.nixlore.dev>
In-Reply-To: <192247@nixpkgs.nixlore.dev>
References: <192247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/192247#issuecomment-1329898880
X-GitHub-Login: 7FM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I might have found the problem, see https://github.com/NixOS/nixpkgs/pull/203534.
The problem appears to be that the `gappsWrapperArgs` are ignored when added in the `postFixup` instead of the `preFixup` phase. Hence, the created wrappers did not contain any `gappsWrapperArgs`, which causes the tests to fail due to the missing `gsettings-schemas` path in `XDG_DATA_DIRS`.
Still need to run the tests, but manually testing and inspecting the wrappers worked just fine.
