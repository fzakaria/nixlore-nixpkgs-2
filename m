From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard: non-invasive fix for permanent disconnects on unstable network (e.g. laptops) from dyndns endpoints
Date: Mon, 02 May 2022 17:28:18 +0000
Message-ID: <140890.c1115151740@nixpkgs.nixlore.dev>
In-Reply-To: <140890@nixpkgs.nixlore.dev>
References: <140890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140890#issuecomment-1115151740
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zarelit I use a better workaround, patching wireguard-tools. By better, I mean wireguard peer services are not restarted. That patch is as follows.

Don't know if there is a way to distinguish between no network connection and EAI_NONAME.
```
From 1b33a0d5eb3b578767162ef465b5994afeb15dac Mon Sep 17 00:00:00 2001
From: linj <linj.dev@outlook.com>
Date: Wed, 24 Nov 2021 21:48:43 +0000
Subject: [PATCH 1/1] make EAI_NONAME transient

When a notebook loses its network connection, EAI_NONAME will appear if
you look up DNS. If dynamicEndpointRefreshSeconds is enabled, this error
will cause the peer systemd service to fail (but with 0 as exit code due
to the while loop) and clean all your wireguard peers due to the
ExecStopPost command. So your wireguard network will not work even after
your network is connected again. You have to restart your main wireguard
service to make it work again.

By applying this patch, this program will not exit if it get EAI_NONAME
error, whose error message is "Name or service not known". Instead, it
will treat this error like other transient errors and retry after a few
seconds. So your peer systemd unit will not exit and your wireguard peer
will not be cleaned. You wireguard network will be useable when you
connect to the network again.
---
 src/config.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/config.c b/config.c
index 211e887..51b90d9 100644
--- a/config.c
+++ b/config.c
@@ -252,7 +252,7 @@ static inline bool parse_endpoint(struct sockaddr *endpoint, const char *value)
 		 *
 		 * So this is what we do, except FreeBSD removed EAI_NODATA some time ago, so that's conditional.
 		 */
-		if (ret == EAI_NONAME || ret == EAI_FAIL ||
+		if (ret == EAI_FAIL ||
 			#ifdef EAI_NODATA
 				ret == EAI_NODATA ||
 			#endif
-- 
2.33.1
```
