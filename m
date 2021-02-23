From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Osmscout server
Date: Tue, 23 Feb 2021 11:16:50 +0000
Message-ID: <108354.c784127387@nixpkgs.nixlore.dev>
In-Reply-To: <108354@nixpkgs.nixlore.dev>
References: <108354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108354#issuecomment-784127387
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 w.r.t ofborg's failing aarch64-linux build, it appears that #111198 landed in staging a little while back and has now made its way into master, breaking the valhalla build. I will investigate what needs to be done for valhalla to build against geos 3.9.0.

As far as the x86_64-linux build is concerned, I have no idea what's going on there:
```
In file included from /build/source/valhalla/midgard/linesegment2.h:7,
                 from /build/source/src/midgard/linesegment2.cc:1:
/build/source/valhalla/midgard/point2.h: In member function 'std::size_t std::hash<valhalla::midgard::Point2>::operator()(const valhalla::midgard::Point2&) const':
/build/source/valhalla/midgard/point2.h:198:5: error: 'uint64_t' was not declared in this scope; did you mean 'u_int64_t'?
  198 |     uint64_t h;
      |     ^~~~~~~~
      |     u_int64_t
/build/source/valhalla/midgard/point2.h:199:54: error: 'h' was not declared in this scope
  199 |     char* b = static_cast<char*>(static_cast<void*>(&h));
      |                                                      ^
In file included from /build/source/valhalla/midgard/obb2.h:7,
                 from /build/source/src/midgard/obb2.cc:1:
/build/source/valhalla/midgard/point2.h: In member function 'std::size_t std::hash<valhalla::midgard::Point2>::operator()(const valhalla::midgard::Point2&) const':
/build/source/valhalla/midgard/point2.h:198:5: error: 'uint64_t' was not declared in this scope; did you mean 'u_int64_t'?
  198 |     uint64_t h;
      |     ^~~~~~~~
      |     u_int64_t
/build/source/valhalla/midgard/point2.h:199:54: error: 'h' was not declared in this scope
  199 |     char* b = static_cast<char*>(static_cast<void*>(&h));
      |                                                      ^
make[2]: *** [src/midgard/CMakeFiles/valhalla-midgard.dir/build.make:82: src/midgard/CMakeFiles/valhalla-midgard.dir/linesegment2.cc.o] Error 1
```
I'll take a closer look once I've sorted the geos 3.9.0 issue.
