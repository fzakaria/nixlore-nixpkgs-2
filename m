From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensnitch, opensnitch-ui: 1.3.6 > 1.4.3
Date: Tue, 14 Dec 2021 19:07:57 +0000
Message-ID: <148612.c993891875@nixpkgs.nixlore.dev>
In-Reply-To: <148612@nixpkgs.nixlore.dev>
References: <148612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148612#issuecomment-993891875
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed it, builds fine now. If everyone wonders on how to fix "inconsistent vendoring" with building go modules, here's what I did:
```
git clone https://github.com/evilsocket/opensnitch.git
cd opensnitch/daemon
nix-shell -p protobuf go-protobuf protoc-gen-go-grpc
make -C ../proto ../daemon/ui/protocol/ui.pb.go
go mod tidy
go mod vendor
go mod install -mod=vendor
git diff --patch go.mod > go-mod.patch
```
I used this patch file in the package script and it works now :)
