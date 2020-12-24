From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.aresponses: 2.0.0 -> 2.0.2
Date: Thu, 24 Dec 2020 11:56:49 +0000
Message-ID: <107458.c750861978@nixpkgs.nixlore.dev>
In-Reply-To: <107458@nixpkgs.nixlore.dev>
References: <107458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107458#issuecomment-750861978
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix build --no-link --keep-going --option build-use-sandbox relaxed -f /home/makefu/.cache/nixpkgs-review/pr-107458/build.nix                                           
builder for '/nix/store/9n3yhiivhqfhx16h2yygxgigcsqarsiq-python3.9-pyipp-0.11.0.drv' failed with exit code 1; last 10 log lines:                                          
      return bytes_body.decode(encoding)                                                                                                                                  
  UnicodeDecodeError: 'utf-8' codec can't decode byte 0xc4 in position 7: invalid continuation byte                                                                       
  =========================== short test summary info ============================                                                                                        
  FAILED tests/test_client.py::test_ipp_request - pyipp.exceptions.IPPResponseE...                                                                                        
  FAILED tests/test_client.py::test_request_port - pyipp.exceptions.IPPResponse...                                                                                        
  FAILED tests/test_client.py::test_unexpected_response - pyipp.exceptions.IPPR...                                                                                        
  FAILED tests/test_client.py::test_ipp_error_0x0503 - pyipp.exceptions.IPPResp...                                                                                        
  FAILED tests/test_interface.py::test_printer - pyipp.exceptions.IPPResponseEr...                                                                                        
  FAILED tests/test_interface.py::test_raw - pyipp.exceptions.IPPResponseError:...                                                                                        
  6 failed, 18 passed in 1.39s                                                                                                                                            
builder for '/nix/store/syjp3wq6wcr13rp3dmgp334wpc5q2qp1-python3.8-pyipp-0.11.0.drv' failed with exit code 1; last 10 log lines:                                          
    File "/nix/store/7wq7a3lk55jm1ij20r7pcalphj40kzrj-python3.8-aiohttp-3.7.3/lib/python3.8/site-packages/aiohttp/web_request.py", line 609, in text                      
      return bytes_body.decode(encoding)                                                                                                                                  
  UnicodeDecodeError: 'utf-8' codec can't decode byte 0xf8 in position 6: invalid start byte                                                                              
  =========================== short test summary info ============================
  FAILED tests/test_client.py::test_ipp_request - pyipp.exceptions.IPPResponseE...
  FAILED tests/test_client.py::test_internal_session - pyipp.exceptions.IPPResp...
  FAILED tests/test_client.py::test_request_tls - pyipp.exceptions.IPPResponseE...
  FAILED tests/test_client.py::test_unexpected_response - pyipp.exceptions.IPPR...
  FAILED tests/test_interface.py::test_printer - pyipp.exceptions.IPPResponseEr...
  5 failed, 19 passed in 1.66s
builder for '/nix/store/q80ab037hhnldywgd0gq0k51kxjnr2z4-python3.7-pyipp-0.11.0.drv' failed with exit code 1; last 10 log lines:
      await request.text()
    File "/nix/store/qqj8ikm9ny3zdcp4whj9lh92xdp0ih8v-python3.7-aiohttp-3.7.3/lib/python3.7/site-packages/aiohttp/web_request.py", line 609, in text
      return bytes_body.decode(encoding)
  UnicodeDecodeError: 'utf-8' codec can't decode byte 0xc5 in position 7: invalid continuation byte
  =========================== short test summary info ============================
  FAILED tests/test_client.py::test_request_tls - pyipp.exceptions.IPPResponseE...
  FAILED tests/test_client.py::test_http_error426 - pyipp.exceptions.IPPRespons...
  FAILED tests/test_client.py::test_ipp_error_0x0503 - pyipp.exceptions.IPPResp...
  FAILED tests/test_interface.py::test_printer - pyipp.exceptions.IPPResponseEr...
  4 failed, 20 passed in 1.36s
cannot build derivation '/nix/store/f5ssf888qkyfd66ai2wyjzqv8r8h49in-env.drv': 3 dependencies couldn't be built
[45 built (3 failed), 458 copied (1411.9 MiB), 292.3 MiB DL]
error: build of '/nix/store/f5ssf888qkyfd66ai2wyjzqv8r8h49in-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/107458
3 packages failed to build:
python37Packages.pyipp python38Packages.pyipp python39Packages.pyipp
```
