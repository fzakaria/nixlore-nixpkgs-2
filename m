From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [WIP] vscode-extensions: support multiple extension registries
Date: Wed, 10 Nov 2021 16:57:45 +0000
Message-ID: <121583.c965544620@nixpkgs.nixlore.dev>
In-Reply-To: <121583@nixpkgs.nixlore.dev>
References: <121583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121583#issuecomment-965544620
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`curl -L -o all-extensions-raw.json "https://open-vsx.org/api/-/search?includeAllVersions=false&offset=0&size=5000"`

`jq -r '.extensions[] | [ .namespace, .name, .version] | @sh | "nix-prefetch-openvsx " + . + "; echo ,"' ./all-extensions-raw.json | parallel -j 32 | tee registry-reference-list.json` seems to work better for me but the best thing would be upstream to provide the hash and we definitely need an incremental update script

Edit: `jq   '.|=sort_by(.publisher,.name)' registry-reference-list.json`
