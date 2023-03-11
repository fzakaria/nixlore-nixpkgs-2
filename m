From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zxing-cpp: 1.4.0 -> 2.1.0
Date: Sat, 11 Mar 2023 19:11:06 +0000
Message-ID: <220579.r1335924135@nixpkgs.nixlore.dev>
In-Reply-To: <220579@nixpkgs.nixlore.dev>
References: <220579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220579#pullrequestreview-1335924135
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Can you check if you can build `gst-plugins-bad-1.20.3` with it? For me it fails due to unconditional `c++17` use:

```
/nix/store/w7y570ccfadwrbpfrpj2mypl6q02bg79-zxing-cpp-2.0.0/include/ZXing/BarcodeFormat.h:59:44: error: 'string_view' is not a member of 'std'
   59 | BarcodeFormat BarcodeFormatFromString(std::string_view str);
      |                                            ^~~~~~~~~~~
/nix/store/w7y570ccfadwrbpfrpj2mypl6q02bg79-zxing-cpp-2.0.0/include/ZXing/BarcodeFormat.h:59:44: note: 'std::string_view' is only available from C++17 onwards
```
