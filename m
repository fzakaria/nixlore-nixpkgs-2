From: "stackshadow" <stackshadow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gitlab: Fix missing getconf
Date: Tue, 06 Jun 2023 12:48:36 +0000
Message-ID: <236277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236277
X-GitHub-Login: stackshadow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Add getconf to fix fail of gitlab startup.

We use prometheus plugin in our gitlab-ee. Since 16.X gitlab fails to startup, because rake can not find getconf used for example in prometheus-client-mmap-0.23.1/lib/prometheus/client/page_size.rb
```
require 'open3'

module Prometheus
  module Client
    module PageSize
      def self.page_size(fallback_page_size: 4096)
        stdout, status = Open3.capture2('getconf PAGESIZE')
        return fallback_page_size if status.nil? || !status.success?

        page_size = stdout.chomp.to_i
        return fallback_page_size if page_size <= 0

        page_size
      end
    end
  end
end
```
###### Things done

Tested on our gitlab-ee instance in production :)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/236277
base-commit: 2c2c0ca4a9375096a339990fd9febdc0c9fcda85
