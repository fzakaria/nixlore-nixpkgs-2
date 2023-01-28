From: "squalus" <squalus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kexi: build fails
Date: Sat, 28 Jan 2023 20:17:56 +0000
Message-ID: <213216.c1407477851@nixpkgs.nixlore.dev>
In-Reply-To: <213216@nixpkgs.nixlore.dev>
References: <213216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213216#issuecomment-1407477851
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

kexi-3.2.0/cmake/modules/FindKexiMarble.cmake
```
   find_file( MARBLE_GLOBAL_HEADER NAMES marble/MarbleGlobal.h PATH_SUFFIXES marble)
...
   file(STRINGS ${MARBLE_GLOBAL_HEADER}
         marble_version_line
         REGEX "^#define[\t ]+MARBLE_VERSION[\t ]+0x([0-9a-fA-F])+.*")
...
    string(REGEX REPLACE
            "^.*MARBLE_VERSION[\t ]+0x([0-9a-fA-F][0-9a-fA-F])([0-9a-fA-F][0-9a-fA-F])([0-9a-fA-F][0-9a-fA-F]).*$"
            "\\1;\\2;\\3" marble_version_list "${marble_version_line}")
```

MarbleGlobal.h does not have the info it's grepping for. Looks like it's in include/marble/marble_version.h instead.
