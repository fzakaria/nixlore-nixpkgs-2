From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.matplotlib: 3.3.4 -> 3.4.1
Date: Tue, 20 Apr 2021 19:34:58 +0000
Message-ID: <119008.c823547572@nixpkgs.nixlore.dev>
In-Reply-To: <119008@nixpkgs.nixlore.dev>
References: <119008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119008#issuecomment-823547572
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why can't they ever be null?

If you are not deliberately passing in null for those inputs they are never triggered in nixpkgs and do not add any real value.

If are disabling tk like ``python3Packages.matplotlib.override { enableGtk3 = false; enableTk = false; enableQt = false; }`` it works perfectly fine in nixpkgs.

Those asserts are being removed since months from darwin frameworks and packages required by boolean flags and are not allowed for new packages because of the above mentioned issues. Disabling features by overriding packages with null is also not discoverable, often not tested in updates and overriding any random input to null most likely will fail packages in unforeseen ways. This also makes spotting problems harder when packages are being removed or are only required on specific platforms as they could be shadowed behind a ``? null``.
