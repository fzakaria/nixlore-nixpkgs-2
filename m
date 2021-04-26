From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: Fix Darwin SDK module
Date: Mon, 26 Apr 2021 23:02:25 +0000
Message-ID: <118781.c827195099@nixpkgs.nixlore.dev>
In-Reply-To: <118781@nixpkgs.nixlore.dev>
References: <118781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118781#issuecomment-827195099
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Or, perhaps we could blacklist just the individual files
```bash
( 
IFS=$'\0'
for file in $(find . ! -path "*/Modules/Platform/Darwin.cmake" -print0); do
  echo fixCmakeFiles "$file"
done
)
```
