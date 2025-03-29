From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Improve logging when running fetchUrl
Date: Sat, 29 Mar 2025 08:17:43 +0000
Message-ID: <156930.c2763228833@nixpkgs.nixlore.dev>
In-Reply-To: <156930@nixpkgs.nixlore.dev>
References: <156930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156930#issuecomment-2763228833
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the heart of the download script

```shell
while [ $curlexit -eq 18 ]; do
     # keep this inside an if statement, since on failure it doesn't abort the script
     if "${curl[@]}" -C - --fail "$url" --output "$downloadedFile"; then
        success=1
        break
     else
        curlexit=$?;
     fi
  done
```

Curl needs access to the downloaded file for `-C -` download continuations to work. That rules out fancy piping. :-(

About the only option left would be to run the actual curl in the background, and then monitor the downloaded file periodically and report on its progress. That is way more complicated to get right though.
