From: "networkException" <networkException@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ungoogled-chromium,chromium+llvm: use versionhistory.googleapis.com over omahaproxy.appspot.com, fix various update script issues
Date: Fri, 14 Apr 2023 17:32:39 +0000
Message-ID: <225281.c1509000202@nixpkgs.nixlore.dev>
In-Reply-To: <225281@nixpkgs.nixlore.dev>
References: <225281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225281#issuecomment-1509000202
X-GitHub-Login: networkException
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since Google just bumped the stable channel for Linux to 112.0.5615.121 I noticed another issue:

Before the last push the script would only fetch the newest release from each channel, causing the code that filters ungoogled-chromium releases to the Linux stable channel to fail. With the newest changes, the script will now fetch all releases for all Linux channels.

Note that Google's CI has not finished publishing release tarballs for 112.0.5615.121, the stable channel currently fails to update.

Also note that the latest ungoogled-chromium release in nixpkgs is a Windows only release, meaning that running the script now would revert ungoogled-chromium back one version to .49. It should work properly once I push ungoogled-chromium release `112.0.5615.121-1`.
