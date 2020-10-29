From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana-loki: 1.6.1 -> 2.0.0
Date: Thu, 29 Oct 2020 01:16:31 +0000
Message-ID: <101986.c718298219@nixpkgs.nixlore.dev>
In-Reply-To: <101986@nixpkgs.nixlore.dev>
References: <101986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101986#issuecomment-718298219
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All errors about something network related not working on Darwin. The tests cannot bind to 127.0.0.1:0 (random port) and cannot lookup `localhost`. :disappointed: 


```
=== RUN   TestPromtail
    promtail_test.go:92: error creating promtail listen tcp: lookup localhost: no such host
    promtail_test.go:79: Failed to start web server to receive logs: listen tcp: lookup localhost: no such host
--- FAIL: TestPromtail (0.00s)
```

```
--- FAIL: TestClient_Handle (0.00s)
    --- FAIL: TestClient_Handle/batch_log_entries_together_until_the_batch_size_is_reached (0.00s)
panic: httptest: failed to listen on a port: listen tcp6 [::1]:0: bind: operation not permitted [recovered]
	panic: httptest: failed to listen on a port: listen tcp6 [::1]:0: bind: operation not permitted
```

```
=== RUN   TestPushTarget
    pushtarget_test.go:37: 
        	Error Trace:	pushtarget_test.go:37
        	Error:      	Received unexpected error:
        	            	listen tcp 127.0.0.1:0: bind: operation not permitted
        	Test:       	TestPushTarget
--- FAIL: TestPushTarget (0.00s)
```
