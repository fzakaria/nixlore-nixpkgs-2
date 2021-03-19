From: "jackgerrits" <jackgerrits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vowpal-wabbit: init at 8.9.2
Date: Fri, 19 Mar 2021 17:29:23 +0000
Message-ID: <116645.c802994998@nixpkgs.nixlore.dev>
In-Reply-To: <116645@nixpkgs.nixlore.dev>
References: <116645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116645#issuecomment-802994998
X-GitHub-Login: jackgerrits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I build it locally the `liballreduce.a` file is 82k.

```ls
dr-xr-xr-x 1 jackgerrits jackgerrits 4.0K Dec 31  1969 .
dr-xr-xr-x 1 jackgerrits jackgerrits 4.0K Dec 31  1969 ..
dr-xr-xr-x 1 jackgerrits jackgerrits 4.0K Dec 31  1969 cmake
-r--r--r-- 1 jackgerrits jackgerrits  82K Dec 31  1969 liballreduce.a
-r--r--r-- 1 jackgerrits jackgerrits  15M Dec 31  1969 libvw.a
-r--r--r-- 1 jackgerrits jackgerrits 5.0M Dec 31  1969 libvw_c_wrapper.so
-r--r--r-- 1 jackgerrits jackgerrits  62K Dec 31  1969 libvw_io.a
dr-xr-xr-x 1 jackgerrits jackgerrits 4.0K Dec 31  1969 pkgconfig
```

The main supported API is the command line tool with `libvw_c_wrapper.so` and `libvw.a` being unstable APIs.

I'd be open to overriding the install step and just installing the bin directory if the file size is of concern?
