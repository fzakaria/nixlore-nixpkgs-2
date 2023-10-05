From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grpc: work around clang limitations
Date: Thu, 05 Oct 2023 21:16:50 +0000
Message-ID: <253530.c1749656806@nixpkgs.nixlore.dev>
In-Reply-To: <253530@nixpkgs.nixlore.dev>
References: <253530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253530#issuecomment-1749656806
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> EDIT: I think passing --argstr and then using -E with another nixpkgs import is flawed.

gRPC has dependencies written in C++, so the crash is probably due to mixing different versions of libc++ in the same process. gRPC and its dependencies all need to be built against the same libc++ (which currently means with the same clang version).
