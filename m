From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intel-media-driver: 19.4.0r -> 20.1.1
Date: Wed, 10 Jun 2020 21:33:21 +0000
Message-ID: <90094.c642279599@nixpkgs.nixlore.dev>
In-Reply-To: <90094@nixpkgs.nixlore.dev>
References: <90094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90094#issuecomment-642279599
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One quick note: The format for the driver version string changed from `Intel iHD driver - 19.4.0` to `Intel iHD driver for Intel(R) Gen Graphics - 20.1.1 ()`. The last part inside of the parentheses would be the Git revision (`git rev-parse --short HEAD`) which obviously doesn't work in our case. For us it should be fine if it's empty but I could also add the short-rev to the Nix expression and pass it to CMake (though this might be error prone as it has to be updated manually on each update):
```
media_driver/cmake/linux/media_compile_flags_linux.cmake:add_definitions(-DMEDIA_VERSION_DETAILS="${GIT_COMMIT}")
```
