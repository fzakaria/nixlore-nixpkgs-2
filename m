From: "gaykitty" <gaykitty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/stargazer: fix route ordering
Date: Fri, 28 Apr 2023 23:13:07 +0000
Message-ID: <228817.c1528183543@nixpkgs.nixlore.dev>
In-Reply-To: <228817@nixpkgs.nixlore.dev>
References: <228817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228817#issuecomment-1528183543
X-GitHub-Login: gaykitty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AndersonTorres Okay, I have modified the route generation to maintain their order. Instead of being a set of sets like:
```
routes = {
  "localhost" = {
    root = "/path";
  };
};
```

It's a list of sets where the key `route` becomes the section name
```
routes = [
  {
    route = "localhost";
    root = "/path";
  }
];
```
