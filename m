From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] LASzip: fix dylib names for darwin and so on
Date: Fri, 04 Aug 2023 19:26:23 +0000
Message-ID: <246974.c1666074367@nixpkgs.nixlore.dev>
In-Reply-To: <246974@nixpkgs.nixlore.dev>
References: <246974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246974#issuecomment-1666074367
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

laszip fails to build on linux.
```
/build/source/src/lasunzipper.cpp:79:46: error: ‘numeric_limits’ is not a member of ‘std’
     79 |     size_t max_bytes_in_output_stream = std::numeric_limits<std::stringstream::int_type>::max();
```
Missing an include? Not choosing a modern enough c++ std?
