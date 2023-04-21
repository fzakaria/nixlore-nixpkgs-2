From: "nifoc" <nifoc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use more lib.optionalString
Date: Fri, 21 Apr 2023 11:43:16 +0000
Message-ID: <222080.c1517698249@nixpkgs.nixlore.dev>
In-Reply-To: <222080@nixpkgs.nixlore.dev>
References: <222080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222080#issuecomment-1517698249
X-GitHub-Login: nifoc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be caused by an invalid nginx configuration.

For non-SSL `server` blocks, it generates a line that only contains a `;`. Example:

```
server {
  ;
  listen 0.0.0.0:80 ;
  ;
  listen [::0]:80 ;
  # ...
```
