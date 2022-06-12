From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libaom: Add support for butteraugli and vmaf tunes
Date: Sun, 12 Jun 2022 07:04:50 +0000
Message-ID: <159461.c1153089039@nixpkgs.nixlore.dev>
In-Reply-To: <159461@nixpkgs.nixlore.dev>
References: <159461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159461#issuecomment-1153089039
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding `propagatedBuildInputs` sounds good.

I think having multiple instances of a library (libaom{enableVmaf=true;} and libaom{enableVmaf=false;}) in a single closure of a library is not very safe. Who know which of two will be loaded first in RAM. I'd suggest just making `libaom{enableVmaf=true;}` case to work and keep gst-plugins-bad just use it.
