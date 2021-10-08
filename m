From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_ACME_=E2=80=9Eupdates=E2=80=9D_my_Let's_encrypt_certificate?= =?utf-8?q?_daily_making_electron_apps_unable_to_connect_to_my_server?=
Date: Fri, 08 Oct 2021 10:31:44 +0000
Message-ID: <140906.c938533606@nixpkgs.nixlore.dev>
In-Reply-To: <140906@nixpkgs.nixlore.dev>
References: <140906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140906#issuecomment-938533606
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @NixOS/acme 

This is functionally a duplicate of #138478 in that adding some higher level "default" options for each of the common option in certs would resolve your request :) I am planning to do this work quite soon, and I will be sure to notify the relevant tickets on the PR.

Wrt what you're attempting to solve for here, full.pem should only be regenerated [if the fullchain.pem is edited](https://github.com/NixOS/nixpkgs/blob/4bed9d16ccae795014fb47df30de1e452f62f313/nixos/modules/security/acme.nix#L387-L394), which in turn should only happen if the certs itself are changed (which should only be on their renewal interval). Is this bug specific to NixOS or is this actually an upstream/lego thing?
