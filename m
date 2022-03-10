From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plantuml-server 1.2021.12 -> 1.2022.2
Date: Thu, 10 Mar 2022 10:41:54 +0000
Message-ID: <163431.c1063911808@nixpkgs.nixlore.dev>
In-Reply-To: <163431@nixpkgs.nixlore.dev>
References: <163431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163431#issuecomment-1063911808
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like timestamps in output `*.war` are differing:
```
nazarewk@nazarewk-krul /tmp/plantuml-server % ls -la            
total 38560
drwxr-xr-x  4 nazarewk users      120 Mar 10 11:39 .
drwxrwxrwt 27 root     root       780 Mar 10 11:38 ..
drwxr-xr-x  5 nazarewk users      200 Mar 10 11:40 plantuml-1
-r--r--r--  1 nazarewk users 19740424 Mar 10 11:34 plantuml-1.war
drwxr-xr-x  5 nazarewk users      200 Mar 10 11:40 plantuml-2
-r--r--r--  1 nazarewk users 19740424 Mar 10 11:36 plantuml-2.war
nazarewk@nazarewk-krul /tmp/plantuml-server % ls -la plantuml-1
total 20
drwxr-xr-x 5 nazarewk users  200 Mar 10 11:40 .
drwxr-xr-x 4 nazarewk users  120 Mar 10 11:39 ..
-rw-r--r-- 1 nazarewk users 1884 Mar 10 10:05 error.jsp
-rw-r--r-- 1 nazarewk users 1150 Mar 10 10:05 favicon.ico
-rw-r--r-- 1 nazarewk users  123 Mar 10 10:05 footer.jspf
-rw-r--r-- 1 nazarewk users 3870 Mar 10 10:05 index.jsp
drwxr-xr-x 3 nazarewk users   80 Mar 10 11:40 META-INF
-rw-r--r-- 1 nazarewk users  947 Mar 10 10:05 plantuml.css
drwxr-xr-x 2 nazarewk users  120 Mar 10 10:05 resource
drwxr-xr-x 4 nazarewk users  100 Mar 10 10:05 WEB-INF
nazarewk@nazarewk-krul /tmp/plantuml-server % ls -la plantuml-2
total 20
drwxr-xr-x 5 nazarewk users  200 Mar 10 11:40 .
drwxr-xr-x 4 nazarewk users  120 Mar 10 11:39 ..
-rw-r--r-- 1 nazarewk users 1884 Mar 10 10:36 error.jsp
-rw-r--r-- 1 nazarewk users 1150 Mar 10 10:36 favicon.ico
-rw-r--r-- 1 nazarewk users  123 Mar 10 10:36 footer.jspf
-rw-r--r-- 1 nazarewk users 3870 Mar 10 10:36 index.jsp
drwxr-xr-x 3 nazarewk users   80 Mar 10 11:40 META-INF
-rw-r--r-- 1 nazarewk users  947 Mar 10 10:36 plantuml.css
drwxr-xr-x 2 nazarewk users  120 Mar 10 10:36 resource
drwxr-xr-x 4 nazarewk users  100 Mar 10 10:36 WEB-INF
nazarewk@nazarewk-krul /tmp/plantuml-server % diff -r plantuml-* 
diff: extra operand 'plantuml-2'
diff: Try 'diff --help' for more information.
2 nazarewk@nazarewk-krul /tmp/plantuml-server % diff -r plantuml-{1,2}
```
