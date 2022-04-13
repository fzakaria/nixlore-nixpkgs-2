From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/generators: uninline recursion depth tracking
Date: Wed, 13 Apr 2022 10:25:33 +0000
Message-ID: <168327.c1097879458@nixpkgs.nixlore.dev>
In-Reply-To: <168327@nixpkgs.nixlore.dev>
References: <168327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168327#issuecomment-1097879458
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can make `withRecursionLimit` a "decorator" of sorts that wraps the serializer function and passes the wrapped copy to itself to allow for recursion. It will make writing serializers slightly more awkward, but the depth tracking will be actually correct.
