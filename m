From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.fastavro: 1.7.4 -> 1.8.2
Date: Mon, 17 Jul 2023 02:01:47 +0000
Message-ID: <243821.c1637281426@nixpkgs.nixlore.dev>
In-Reply-To: <243821@nixpkgs.nixlore.dev>
References: <243821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243821#issuecomment-1637281426
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

not clear to me whether failures are relevant:
```
error: builder for '/nix/store/5hqy1zcc5lp2rw37hd83mvpq60rn4w3z-python3.10-confluent-kafka-2.1.1.drv' failed with exit code 134;                                              
       last 10 log lines:                                                                                                                                                     
       >   File "/nix/store/0mxk362qsniwdkjxwyh30znn2wcr7xaj-python3.10-pluggy-1.0.0/lib/python3.10/site-packages/pluggy/_hooks.py", line 265 in __call__                     
       >   File "/nix/store/51jj1gb347wlsyb6h71i66n9mx28l1yg-python3.10-pytest-7.2.1/lib/python3.10/site-packages/_pytest/config/__init__.py", line 167 in main               
       >   File "/nix/store/51jj1gb347wlsyb6h71i66n9mx28l1yg-python3.10-pytest-7.2.1/lib/python3.10/site-packages/_pytest/config/__init__.py", line 190 in console_main       
       >   File "/nix/store/51jj1gb347wlsyb6h71i66n9mx28l1yg-python3.10-pytest-7.2.1/lib/python3.10/site-packages/pytest/__main__.py", line 5 in <module>                     
       >   File "/nix/store/9c03r86hcdn43dm3hsgjirifvyzfkhwh-python3-3.10.12/lib/python3.10/runpy.py", line 86 in _run_code                                                   
       >   File "/nix/store/9c03r86hcdn43dm3hsgjirifvyzfkhwh-python3-3.10.12/lib/python3.10/runpy.py", line 196 in _run_module_as_main                                        
       >                                                                                                                                                                      
       > Extension modules: _cffi_backend, confluent_kafka.cimpl, fastavro._logical_readers, fastavro._schema, fastavro._read, fastavro._logical_writers, fastavro._validation
, fastavro._write, pvectorc, google.protobuf.pyext._message (total: 10)                                                                                                       
       > /nix/store/y6vyvsfcpdqimkgqxja26f5crah2ji21-pytest-check-hook/nix-support/setup-hook: line 53:   271 Aborted                 (core dumped) /nix/store/9c03r86hcdn43dm
3hsgjirifvyzfkhwh-python3-3.10.12/bin/python3.10 -m pytest --ignore="tests/integration/"                                                                                      
       > /nix/store/fzb9wy1yz0hn69vxw12954szvrjnjjgk-stdenv-linux/setup: line 1596: pop_var_context: head of shell_variables not a function context                           
       For full logs, run 'nix log /nix/store/5hqy1zcc5lp2rw37hd83mvpq60rn4w3z-python3.10-confluent-kafka-2.1.1.drv'.                                                         
error: 1 dependencies of derivation '/nix/store/hgshc81kb85dp7ml5nm0m8cprny2gbqy-python3.10-bytewax-0.16.0.drv' failed to build                                               
error: 1 dependencies of derivation '/nix/store/fr10afy6yvv98l67cjslxwwmz8kj172n-python3.10-streamz-0.6.4.drv' failed to build                                                
error: builder for '/nix/store/m86g6bn0238h9l63a7ln1qp81jxgdmhy-python3.11-confluent-kafka-2.1.1.drv' failed with exit code 134;                                              
       last 10 log lines:                                                                                                                                                     
       >   File "/nix/store/mw6473pbxvvwgissqnpn3qpd9iwhmlrr-python3.11-pluggy-1.0.0/lib/python3.11/site-packages/pluggy/_hooks.py", line 265 in __call__                     
       >   File "/nix/store/36h55m7g7qr9015rj350r6njq1nx5qk0-python3.11-pytest-7.2.1/lib/python3.11/site-packages/_pytest/config/__init__.py", line 167 in main               
       >   File "/nix/store/36h55m7g7qr9015rj350r6njq1nx5qk0-python3.11-pytest-7.2.1/lib/python3.11/site-packages/_pytest/config/__init__.py", line 190 in console_main       
       >   File "/nix/store/36h55m7g7qr9015rj350r6njq1nx5qk0-python3.11-pytest-7.2.1/lib/python3.11/site-packages/pytest/__main__.py", line 5 in <module>                     
       >   File "<frozen runpy>", line 88 in _run_code                                                                                                                        
       >   File "<frozen runpy>", line 198 in _run_module_as_main                                                                                                             
       >                                                                                                                                                                      
       > Extension modules: _cffi_backend, confluent_kafka.cimpl, fastavro._logical_readers, fastavro._schema, fastavro._read, fastavro._logical_writers, fastavro._validation, fastavro._write, pvectorc, google.protobuf.pyext._message (total: 10)
       > /nix/store/q9qnqp6kqyg17bjsyf64259mkw78g2w5-pytest-check-hook/nix-support/setup-hook: line 53:   271 Aborted                 (core dumped) /nix/store/k43ppvy4jxbvg65gwihsn48c10nnaali-python3-3.11.4/bin/python3.11 -m pytest --ignore="tests/integration/" 
       > /nix/store/fzb9wy1yz0hn69vxw12954szvrjnjjgk-stdenv-linux/setup: line 1596: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/m86g6bn0238h9l63a7ln1qp81jxgdmhy-python3.11-confluent-kafka-2.1.1.drv'.
error: 1 dependencies of derivation '/nix/store/i5s2klcpfxrvzb3c22wvgk92rv5ql3sr-python3.11-streamz-0.6.4.drv' failed to build
error: builder for '/nix/store/f7y8s8kqb68shhjdjf66v22shr0m78qz-python3.11-apache-beam-2.45.0.drv' failed with exit code 3;
       last 10 log lines:
       >     _wait_once(wait_fn, MAXIMUM_WAIT_TIMEOUT, spin_cb)
       >   File "/nix/store/3l3zz20fa8z1zhkardlgh5h843s9mzhf-python3.11-grpcio-1.54.2/lib/python3.11/site-packages/grpc/_common.py", line 112, in _wait_once
       >     wait_fn(timeout=timeout)
       >   File "/nix/store/k43ppvy4jxbvg65gwihsn48c10nnaali-python3-3.11.4/lib/python3.11/threading.py", line 324, in wait
       >     gotit = waiter.acquire(True, timeout)
       >             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       > KeyboardInterrupt
       >
       > ========= 1 failed, 1458 passed, 687 skipped, 31584 warnings in 29.64s =========
       > /nix/store/fzb9wy1yz0hn69vxw12954szvrjnjjgk-stdenv-linux/setup: line 1596: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/f7y8s8kqb68shhjdjf66v22shr0m78qz-python3.11-apache-beam-2.45.0.drv'.
error: 6 dependencies of derivation '/nix/store/l7v2g53lcak6h95xp9ax6zwciqsdb1yz-review-shell.drv' failed to build
```
