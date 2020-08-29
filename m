From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k2pdfopt is missing tesseract data
Date: Sat, 29 Aug 2020 03:23:38 +0000
Message-ID: <96492.c683229007@nixpkgs.nixlore.dev>
In-Reply-To: <96492@nixpkgs.nixlore.dev>
References: <96492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96492#issuecomment-683229007
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/pull/93631/commits/56f6a3453d5ab83dc91044f07356c2f66c2c41c2 added to the PR to update k2pdfopt to 2.53: https://github.com/NixOS/nixpkgs/pull/93631

Looks like we just need to set `TESSDATA_PREFIX`.  In order to use a different language, use (for example): `-ocrlang chi_tra`.
To see the list of available languages run `k2pdfopt -ocrlang ?`
See also: https://www.willus.com/k2pdfopt/help/ocr.shtml
