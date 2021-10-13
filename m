From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake/setup-hook.sh: don't change timestamp of unmodified files
Date: Wed, 13 Oct 2021 08:37:18 +0000
Message-ID: <141465.c942066470@nixpkgs.nixlore.dev>
In-Reply-To: <141465@nixpkgs.nixlore.dev>
References: <141465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141465#issuecomment-942066470
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The diff now is only on directory timestamp (which is changed by a temporary file):

```
│ │ │ │ │ ├── file list
│ │ │ │ │ │ @@ -1,15 +1,15 @@
│ │ │ │ │ │ -drwxr-xr-x   0        0        0        0 2021-10-13 08:30:43.545980 ./
│ │ │ │ │ │ +drwxr-xr-x   0        0        0        0 2021-10-13 08:33:14.037512 ./
│ │ │ │ │ │  -rw-r--r--   0        0        0      974 2021-08-06 09:06:25.000000 ./CMakeLists.txt
│ │ │ │ │ │  -rw-r--r--   0        0        0     7322 2021-08-06 09:06:25.000000 ./kirigami-app.png
```

Let's fix the tarball generation instead.
