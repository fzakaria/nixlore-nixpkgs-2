From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] homeassistant: 0.113.0 -> 0.113.3
Date: Sun, 02 Aug 2020 09:00:23 +0000
Message-ID: <94475.c667647926@nixpkgs.nixlore.dev>
In-Reply-To: <94475@nixpkgs.nixlore.dev>
References: <94475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94475#issuecomment-667647926
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The timeout given here is probably a bit too tight:

```patch
diff --git a/tests/test_core.py b/tests/test_core.py
index 12ed00fde2..877eac226a 100644
--- a/tests/test_core.py
+++ b/tests/test_core.py
@@ -1447,7 +1447,7 @@ async def test_chained_logging_hits_log_timeout(hass, caplog):
             return
         hass.async_create_task(_task_chain_1())
 
-    with patch.object(ha, "BLOCK_LOG_TIMEOUT", 0.0001):
+    with patch.object(ha, "BLOCK_LOG_TIMEOUT", 0.001):
         hass.async_create_task(_task_chain_1())
         await hass.async_block_till_done()
 ```

I'll raise this issue upstream.
