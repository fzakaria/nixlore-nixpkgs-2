From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2023-08-11
Date: Mon, 14 Aug 2023 15:30:03 +0000
Message-ID: <248496.c1677555941@nixpkgs.nixlore.dev>
In-Reply-To: <248496@nixpkgs.nixlore.dev>
References: <248496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248496#issuecomment-1677555941
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The opencv failures are also fallout from protobuf now exposing cxxStandard sensitive abseil types in it's public headers. I believe the best way to solve this would be #196718 (or just building abseil with c++17 on all platforms). Just building opencv with c++17 does not work, because `libopencv_dnn` hardcodes c++11 and fails.

I think for the scope of this staging cycle we should try to pin opencv to use `protobuf3_21`.
**Edit**: https://github.com/opencv/opencv/issues/23791
