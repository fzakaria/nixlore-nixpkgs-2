From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lemmy-ui fails to build
Date: Sun, 16 Jan 2022 16:10:03 +0000
Message-ID: <153794.c1013903877@nixpkgs.nixlore.dev>
In-Reply-To: <153794@nixpkgs.nixlore.dev>
References: <153794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153794#issuecomment-1013903877
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for taking a look!
prost is a protobuf library. You'll have to add at least the two following to the server
```
PROTOC = "${protobuf}/bin/protoc";
PROTOC_INCLUDE = "${protobuf}/include";
nativeBuildInputs = [ protobuf ];
```
(don't forget to add the protobuf dependency as an argument)

let me know if anything doesn't make sense. Feel free to post if you run into troubles.
