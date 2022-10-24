From: "eigengrau" <eigengrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/zsh prefers completions shipped with Zsh over completions shipped with installed packages
Date: Mon, 24 Oct 2022 16:42:09 +0000
Message-ID: <197502.c1289306206@nixpkgs.nixlore.dev>
In-Reply-To: <197502@nixpkgs.nixlore.dev>
References: <197502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197502#issuecomment-1289306206
X-GitHub-Login: eigengrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh boy, the debugging gods really like throwing us the wrench today. But before we doubt our sanity (because the code definitely says that we just use whatever ships with Zsh first), I think I can explain: master has Zsh 5.9, which apparently includes a somewhat more functional, but still limited curl completion as part of Zsh. So I posit that you are still seeing those and not the shiny set of completions that ship with curl. Check this out…

This is what I expect you will see on your system or any system built from nixpkgs master:
```sh
$ _curl && which _curl
_curl () {
	_gnu_generic || _urls "$@"
}
```
These are the curl completions that ship with Zsh 5.9. They are better than 5.8, but still limited:
```
--data         -d  -- HTTP POST data                                                                                                                                                      
--fail         -f  -- Fail fast with no output on HTTP errors                                                                                                                             
--help         -h  -- Get help for commands                                                                                                                                               
--include      -i  -- Include protocol response headers in the output                                                                                                                     
--output       -o  -- Write to file instead of stdout                                                                                                                                     
--remote-name  -O  -- Write output to a file named as the remote file                                                                                                                     
--silent       -s  -- Silent mode                                                                                                                                                         
--upload-file  -T  -- Transfer local FILE to destination                                                                                                                                  
--user         -u  -- <user-password> Server user and password                                                                                                                            
--user-agent   -A  -- Send User-Agent <name> to server                                                                                                                                    
--verbose      -v  -- Make the operation more talkative                                                                                                                                   
--version      -V  -- Show version number and quit     
```
But if you fix the fpath as per #197503, so that we prefer completions that come from installed packages (and which are found in the system profile), we get the completions that ship with curl:
```
#                                                                                                                                                                                          root@nixos:~/tmp/delme-vm/ > curl -
zsh: do you wish to see all 985 possibilities (247 lines)? y
-
--abstract-unix-socket                     -- Connect via abstract Unix domain socket                                                                                                     
--alt-svc                                  -- Enable alt-svc with this cache file                                                                                                         
--anyauth                                  -- Pick any authentication method                                                                                                              
--append                      -a           -- Append to target file when uploading                                                                                                        
--aws-sigv4                                -- Use AWS V4 signature authentication                                                                                                         
--basic                                    -- Use HTTP Basic Authentication                                                                                                               
--cacert                                   -- CA certificate to verify peer against                                                                                                       
--capath                                   -- CA directory to verify peer against                                                                                                         
--cert                        -E           -- Client certificate file and password                                                                                                        
--cert-status                              -- Verify the status of the server cert via OCSP-staple                                                                                        
--cert-type                                -- Certificate type (DER/PEM/ENG/P12)                                                                                                          
--ciphers                                  -- SSL ciphers to use                                                                                                                          
--compressed                               -- Request compressed response                                                                                                                 
--compressed-ssh                           -- Enable SSH compression                                                                                                                      
--config                      -K           -- Read config from a file                                                                                                                     
--connect-timeout                          -- Maximum time allowed for connection                                                                                                         
--connect-to                               -- Connect to host                                                                                                                             
--continue-at                 -C           -- Resumed transfer offset                                                                                                                     
--cookie                      -b           -- Send cookies from string/file                                                                                                               
--cookie-jar                  -c           -- Write cookies to <filename> after operation                                                                                                 
--create-dirs                              -- Create necessary local directory hierarchy                                                                                                  
--create-file-mode                         -- File mode for created files                                                                                                                 
--crlf                                     -- Convert LF to CRLF in upload                                                                                                                
--crlfile                                  -- Use this CRL list                                                                                                                           
--curves                                   -- (EC) TLS key exchange algorithm(s) to request                                                                                               
--data                        -d           -- HTTP POST data                                                                                                                              
--data-ascii                               -- HTTP POST ASCII data                                                                                                                        
--data-binary                              -- HTTP POST binary data                                                                                                                       
--data-raw                                 -- HTTP POST data, '@' allowed                                                                                                                 
--data-urlencode                           -- HTTP POST data URL encoded                                                                                                                  
--delegation                               -- GSS-API delegation permission                                                                                                               
--digest                                   -- Use HTTP Digest Authentication                                                                                                              
--disable                     -q           -- Disable .curlrc                                                                                                                             
--disable-eprt                             -- Inhibit using EPRT or LPRT                                                                                                                  
--disable-epsv                             -- Inhibit using EPSV                                                                                                                          
--disallow-username-in-url                 -- Disallow username in URL                                                                                                                    
--dns-interface                            -- Interface to use for DNS requests                                                                                                           
--dns-ipv4-addr                            -- IPv4 address to use for DNS requests                                                                                                        
--dns-ipv6-addr                            -- IPv6 address to use for DNS requests                                                                                                        
--dns-servers                              -- DNS server addrs to use                                                                                                                     
--doh-cert-status                          -- Verify the status of the DoH server cert via OCSP-staple                                                                                    
--doh-insecure                             -- Allow insecure DoH server connections                                                                                                       
--doh-url                                  -- Resolve host names over DoH                                                                                                                 
--dump-header                 -D           -- Write the received headers to <filename>                                                                                                    
--egd-file                                 -- EGD socket path for random data                                                                                                             
--engine                                   -- Crypto engine to use                                                                                                                        
--etag-compare                             -- Pass an ETag from a file as a custom header                                                                                                 
--etag-save                                -- Parse ETag from a request and save it to a file                                                                                             
--expect100-timeout                        -- How long to wait for 100-continue                                                                                                           
--fail                        -f           -- Fail fast with no output on HTTP errors                                                                                                     
--fail-early                               -- Fail on first transfer error, do not continue                                                                                               
--fail-with-body                           -- Fail on HTTP errors but save the body                                                                                                       
--false-start                              -- Enable TLS False Start                                                                                                                      
--form-escape                              -- Escape multipart form field/file names using backslash                                                                                      
--form-string                 --form   -F  -- Specify multipart MIME data                                                                                                                 
--ftp-account                              -- Account data string                                                                                                                         
--ftp-alternative-to-user                  -- String to replace USER [name]                                                                                                               
--ftp-create-dirs                          -- Create the remote dirs if not present                                                                                                       
--ftp-method                               -- Control CWD usage                                                                                                                           
--ftp-pasv                                 -- Use PASV/EPSV instead of PORT                                                                                                               
--ftp-port                    -P           -- Use PORT instead of PASV                                                                                                                    
--ftp-pret                                 -- Send PRET before PASV                                                                                                                       
--ftp-skip-pasv-ip                         -- Skip the IP address for PASV                                                                                                                
--ftp-ssl-ccc                              -- Send CCC after authenticating                                                                                                               
--ftp-ssl-ccc-mode                         -- Set CCC mode                                                                                                                                
--ftp-ssl-control                          -- Require SSL/TLS for FTP login, clear for transfer                                                                                           
--get                         -G           -- Put the post data in the URL and use GET                                                                                                    
--globoff                     -g           -- Disable URL sequences and ranges using {} and []                                                                                            
--happy-eyeballs-timeout-ms                -- Time for IPv6 before trying IPv4
… and on and on
```
Does that make sense resp. can you verify that you still only see the curl completions that come with Zsh on your system?
