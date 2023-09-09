From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] noto-fonts-emoji: Package both color and monochrome variants
Date: Sat, 09 Sep 2023 13:30:58 +0000
Message-ID: <254149.c1712512753@nixpkgs.nixlore.dev>
In-Reply-To: <254149@nixpkgs.nixlore.dev>
References: <254149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254149#issuecomment-1712512753
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I moved the file hashes to a second file (now in SRI format), and added a script to automate the update process, which:
- fetches the metadata, if an API key is available (and otherwise uses the stale metadata in the JSON file) ;
- downloads and hashes each new URL (this part does not require an API key) ;
- atomically updates the JSON files with the metadata and hashes.
