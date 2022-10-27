From: "madjam002" <madjam002@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to update modified time on files in docker image
Date: Thu, 27 Oct 2022 14:41:49 +0000
Message-ID: <196804.c1293631007@nixpkgs.nixlore.dev>
In-Reply-To: <196804@nixpkgs.nixlore.dev>
References: <196804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196804#issuecomment-1293631007
X-GitHub-Login: madjam002
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can just patch `build-support/docker/default.nix` to remove all occurrences of `--mtime="@$SOURCE_DATE_EPOCH"` and then it works fine.

I have the same issue where I want to serve static assets and the modified date/time is needed like you said, this fixes it for me.
